From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshs init at 3.2.0
Date: Sun, 10 Jul 2022 18:22:13 +0000
Message-ID: <180959.rc917430520@nixpkgs.nixlore.dev>
In-Reply-To: <180959.patch.190a8c326c5c@nixpkgs.nixlore.dev>
References: <180959@nixpkgs.nixlore.dev> <180959.patch.190a8c326c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180959#discussion_r917430520
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sshs/default.nix b/pkgs/development/tools/sshs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "D9doNVb2sTnzM8tF8cSJbIoaIYjGurkUHEyhcE3OqQg=";
> +  };
> +
> +  vendorSha256 = "QWFz85bOrTnPGum5atccB5hKeATlZvDAt32by+DO/Fo=";
> +
> +  meta = with lib; {

This will allow for updating via [nixpkgs-update](https://github.com/ryantm/nixpkgs-update).

```suggestion
  passthru.updateScript = nix-update-script {
    attrPath = pname;
  };

  meta = with lib; {
```
