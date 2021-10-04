From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellz: init at 1.6.0
Date: Mon, 04 Oct 2021 08:10:00 +0000
Message-ID: <139762.rc721132047@nixpkgs.nixlore.dev>
In-Reply-To: <139762.rc719799175@nixpkgs.nixlore.dev>
References: <139762@nixpkgs.nixlore.dev> <139762.rc719799175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139762#discussion_r721132047
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/shellz/default.nix b/pkgs/tools/security/shellz/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "evilsocket";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1mhl1y0jkycyl1hgwxavxkm1f6kdx1sz3bvpmkr46sdijji06imi";
> +  };
> +
> +  vendorSha256 = "14rd9xd7s5sfmxgv5p9ka8x12xcimv5hrq7hzy0d1c3ddf50rr7n";

Would only be a 4 MB win (approx. 9 %) for us if we strip the debugging information. As far as I remember is the DWARF symbol table omitted by default in Nix or at least the output looks like that nowadays.

```bash
...:~/shellz]$ du -h shellz-*
35M	shellz-s-w
39M	shellz-w
48M	shellz-unstripped
```
