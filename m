From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.piaf: init 0.1.0
Date: Sun, 31 Oct 2021 06:21:48 +0000
Message-ID: <143129.rc739763428@nixpkgs.nixlore.dev>
In-Reply-To: <143129.rc738051446@nixpkgs.nixlore.dev>
References: <143129@nixpkgs.nixlore.dev> <143129.rc738051446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143129#discussion_r739763428
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gluten/default.nix b/pkgs/development/ocaml-modules/gluten/default.nix
> @@ -0,0 +1,15 @@
> +{ callPackage
> +, bigstringaf
> +, faraday
> +}:
> +
> +(callPackage ./generic.nix { }) {

The problem is the complexity of the set-up: there might be unexpected behaviors (say, how to override the `lib` argument to `gluten` package? hopefully, nobody will need to do such a thing) or maintainability issues.

That being said, I don’t know if there is a better way to do… In similar cases, I tend to define the base package (here `gluten`) as usual and then make the derived package (e.g., `gluten-lwt`) `inherit` the parts that it shares with its “parent”. I’m not saying that you have to do it this way, I’m just looking for simple and efficient patterns.
