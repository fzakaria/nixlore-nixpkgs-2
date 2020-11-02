From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Mon, 02 Nov 2020 04:10:17 +0000
Message-ID: <102265.rc515731528@nixpkgs.nixlore.dev>
In-Reply-To: <102265.rc515553563@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.rc515553563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515731528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timekeeper/default.nix b/pkgs/applications/office/timekeeper/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "timekeeper";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bburdette";
> +    repo = "TimeKeeper";
> +    rev = "363a3f0033fcca2d45b0d1f0fc74d6470c9db10d";

Using tags is preferred since due to a way GitHub is designed, a commit can refer to arbitrary fork of the repository, which makes it hard to review. Tags should not really change once created, otherwise an attacker could, for example, introduce a backdoor and change a tag to include it. Fortunately, the hash would change and notify us of something foul going on. Seriously, if there is a problem with the release, the project can just commit fixes and create new tag + 1.
