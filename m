From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base16-universal-manager: init at 1.0
Date: Sat, 08 May 2021 19:38:21 +0000
Message-ID: <121995.rc628788292@nixpkgs.nixlore.dev>
In-Reply-To: <121995.patch.dab5fdee8171@nixpkgs.nixlore.dev>
References: <121995@nixpkgs.nixlore.dev> <121995.patch.dab5fdee8171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121995#discussion_r628788292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/base16-universal-manager/default.nix b/pkgs/applications/misc/base16-universal-manager/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pinpox";
> +    repo = "base16-universal-manager";
> +    rev = "v${version}";
> +    sha256 = "11kal7x0lajzydbc2cvbsix9ympinsiqzfib7dg4b3xprqkyb9zl";
> +  };
> +  vendorSha256 = "19rba689319w3wf0b10yafydyz01kqg8b051vnijcyjyk0khwvsk";
> +  meta = with lib; {

```suggestion
buildGoModule rec {
  pname = "base16-universal-manager";
  version = "1.0";

  src = fetchFromGitHub {
    owner = "pinpox";
    repo = "base16-universal-manager";
    rev = "v${version}";
    sha256 = "11kal7x0lajzydbc2cvbsix9ympinsiqzfib7dg4b3xprqkyb9zl";
  };

  vendorSha256 = "19rba689319w3wf0b10yafydyz01kqg8b051vnijcyjyk0khwvsk";

  meta = with lib; {
```
