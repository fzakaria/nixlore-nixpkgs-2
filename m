From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degrib: init at 2.25
Date: Thu, 15 Jun 2023 00:57:48 +0000
Message-ID: <237714.c1592175867@nixpkgs.nixlore.dev>
In-Reply-To: <237714@nixpkgs.nixlore.dev>
References: <237714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237714#issuecomment-1592175867
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius
> 
> This seems like a bit of arbitrary gatekeeping to me, especially given the simplicity of the derivation. Show me a policy that says old software shouldn't be included in Nixpkgs, or give me some pathway (documentation) to doing what you're suggesting.

Sure,

https://nixos.github.io/release-wiki/Feature-Freeze-Announcement.html / https://github.com/NixOS/nixpkgs/projects/18

We actively pick up the garbage, therefore, please do not introduce ancient software for the sake of introducing them, there is a need for a rationale for this. This is currently a leaf package and arguably this could be said to be harmless, except that it does not even compile with modern libraries, bringing me to the next paragraph.

> Are you aware of what this software does when you comment on its "vulnerabilities"? Why are the vulnerabilities important to you in this context?

There are multiple arguments here.

- I care about the correctness of Nixpkgs as a database, people scanning outpaths and discovering undeclared zlib/lxml/whatever vendored libraries in an outpath which could be carrying vulnerabilities are a problem. Even if we are not perfect on this side, it is not a reason to introduce more of that. Adding a `knownVulnerability` (even a single item as suggested in Security Discussion) is enough to carry this information in an **honest** way.
- From what I read about the documentation of this software, it does read untrusted inputs in various ways (databases & files), therefore, it is realistic that something could be abused just by abusing known 218301283 days vulnerabilities given the ancient dependencies.

I would find it extremely disappointing that we would ship software with dishonest metadata for the sake of convenience, nixpkgs is nice because it strives to be rigorous.

> tarballs.nixos.org already is load-bearing and very important infrastructure for the majority of Nixpkgs. Do you think this 6MB tarball for an obscure program impacts the load that much?

If your objective is to archive this software, betting on tarballs.nixos.org continued existence in the future is probably wrong, as shown by recent events. If anything else, we should rather collaborate with the relevant projects on those and work on https://github.com/nix-community/nixpkgs-swh. My point is that if your only rationale for adding this package is archiving, there are only downsides, including relying on tarballs.nixos.org.

> Do you think this 6MB tarball for an obscure program impacts the load that much?

It depends, if we store only the source, I don't care, but then you have to do `hydraPlatforms = [ ];` and you don't get cache. If we don't, how many times are we going to store those extra binaries for the sake of archiving this piece of software?

I don't care about this particular example really, I care about setting precedents on this type of package. Growth of nixpkgs is a concern and while I don't want us to care about adding modern/recent/useful/new packages, I don't want us to feel it is completely okay to add all ancient software for the sake of making nixpkgs include nixpkgs-retrocomputing or nixpkgs-legacy.

If that's what you are interested in, it's completely fair to start a NUR, a new nixpkgs-ancient repository, etc. for that sake. You can even use Cachix + Flake to make it convenient.

And again, this is not against you or to gatekeep you, I just don't want anyone (not only you) to think this is completely fine to start archiving software via packaging in nixpkgs. We do not have the means to support this in nixpkgs, please use Software Heritage, they have more than 2 PB of storage for all kind of crazy things and on-payroll sysadmins.

Finally, I do not have real power to prevent you from doing that PR anyway, but I am extremely against including this package as-is.
