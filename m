From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-remote-hg: fix; refactor
Date: Sat, 15 Aug 2020 08:11:05 +0000
Message-ID: <93298.rc470952816@nixpkgs.nixlore.dev>
In-Reply-To: <93298.patch.8c05e036ea48@nixpkgs.nixlore.dev>
References: <93298@nixpkgs.nixlore.dev> <93298.patch.8c05e036ea48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93298#discussion_r470952816
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,36 +1,33 @@
> [...]
> +  nativeBuildInputs = [
>      asciidoc xmlto docbook_xsl docbook_xml_dtd_45 libxslt libxml2
>    ];
>  
> -  doCheck = false;
> -
> -  installFlags = [ "HOME=\${out}" "install-doc" ];
> +  pythonPath = with python3Packages; [ mercurial ];

now that it's a pythonApplication
```suggestion
  propagatedBuilInputs = with python3Packages; [ mercurial ];
```

but it doesn't really matter
