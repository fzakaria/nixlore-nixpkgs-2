From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Sat, 06 Aug 2022 13:48:40 +0000
Message-ID: <185231.c1207218230@nixpkgs.nixlore.dev>
In-Reply-To: <185231@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#issuecomment-1207218230
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice CI errors on docs.

$ nix-shell
$ nix-build nixos/release.nix -A manual.x86_64-linux

![image](https://user-images.githubusercontent.com/5861043/183251899-26076994-a99d-4ed3-85bb-065fa30cc97f.png)

> Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

> Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`)

By adding a `defaultText` attribute you can solve this problem.

Docs reference:
* https://nixos.org/manual/nixos/unstable/#sec-writing-documentation
* https://nixos.org/manual/nixpkgs/unstable/#chap-contributing

By running: `./nixos/doc/manual/md-to-db.sh`

It will update the file: `from_md/release-notes/rl-2211.section.xml`.

With content:
```
      <listitem>
        <para>
          <literal>k3s</literal> supports <literal>clusterInit</literal>
          option, and it is enabled by default, for servers.
        </para>
      </listitem>
```
The file `from_md/release-notes/rl-2211.section.xml` should be included in this PR.
