From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babelfish: init at 0.1.3
Date: Tue, 12 Jan 2021 20:56:15 +0000
Message-ID: <108946.rc556089069@nixpkgs.nixlore.dev>
In-Reply-To: <108946.rc556075226@nixpkgs.nixlore.dev>
References: <108946@nixpkgs.nixlore.dev> <108946.rc556075226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108946#discussion_r556089069
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/babelfish.nix b/pkgs/shells/fish/babelfish.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  vendorSha256 = "0xjy50wciw329kq1nkd7hhaipcp4fy28hhk6cdq21qwid6g21gag";
> +
> +  meta = with lib; {
> +    description = "Translate bash scripts to fish";
> +    homepage = "https://github.com/bouk/babelfish";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bouk kevingriffin ];

Platforms is set in `buildGoModule` so it will be built and cached by hydra.

https://github.com/NixOS/nixpkgs/blob/213286bb181c9b6588bb5c4fa130301cefc90dd0/pkgs/development/go-modules/generic/default.nix#L236

https://hydra.nixos.org/jobset/nixpkgs/trunk/jobs-tab?filter=babelfish
