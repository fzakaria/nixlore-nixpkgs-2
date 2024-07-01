From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay for redistributable + relocatable packages
Date: Mon, 01 Jul 2024 09:41:13 +0000
Message-ID: <214832.c2199694892@nixpkgs.nixlore.dev>
In-Reply-To: <214832@nixpkgs.nixlore.dev>
References: <214832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214832#issuecomment-2199694892
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Instead software would need to be patched somehow to resolve these references correctly

The most comprehensive namespace- and proot-free (but linux-specific) solution I heard of is `guix pack -RR` which uses a combination of fakechroot and rtld audit, cf. https://hpc.guix.info/blog/2020/05/faster-relocatable-packs-with-fakechroot/ and https://github.com/NixOS/bundlers/issues/18#issue-2200832714. I think this only applies to executables

> /lib64/ld-linux-x86-64.so.2

Well this sounds tricky. It's not deployed on NixOS by default. In case of executables, a statically linked wrapper is probably a good compromise

> What sort of changes are required for these packages to be redistributable/relocatable?

Honestly, testing `$ORIGIN`-relative RUNPATHs would be a _great_ start. If relative paths don't break software on Nix-ful systems (and they might; we probably can't just patchelf post hoc because of string lengths), it's a good indication that at least the dynamic loading will keep working after relocation.

> What packages are good candidates for additional overrides/changes required to be redistributable and relocatable?

I'd benefit greatly from being able to "relocate" `python3.withPackages (ps: [ ps.torch ])`. I'm currently relying on `singularityTools.buildImage` instead. It's a similar situation: a no-namespaces environment
