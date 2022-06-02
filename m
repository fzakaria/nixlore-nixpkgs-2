From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 19:17:23 +0000
Message-ID: <173937.rc888302872@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888158869@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888158869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888302872
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +, wrapPython
> +}:
> +
> +let
> +  # Original repository has three submodules: openvpn3-core, asio and
> +  # googletests.It's a huge pain, so we fetch openvpn3-core by hand
> +  # and use the existing derivation for googletests. asio just works,
> +  # apparently.

> As I understand it, `fetchSubmodules` would force `fetchFromGitHub` use a `fetchGit` backend, which is slower; furthermore, all fetching submodules really does is force us into vendored dependencies and lower the amount of lines of code. I don't see a good reason to do this.

The `fetchGit` cost would've been nullified by one of my other (also wrong) reviews probably needing it. I liked it for the cleanliness factor, but I now see that isn't worth it (^:
