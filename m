From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pdfstudioviewer: init at 2021.1.2
Date: Wed, 19 Jan 2022 04:20:58 +0000
Message-ID: <155146.rc787338411@nixpkgs.nixlore.dev>
In-Reply-To: <155146.rc786558822@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev> <155146.rc786558822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146#discussion_r787338411
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    jdk11 # only for unpacking .jar.pack files
> +  ];
> +
> +  desktopItems = [(makeDesktopItem {
> +       name = "${pname}${year}";
> +       desktopName = "PDF Studio";
> +       genericName = "View and edit PDF files";
> +       exec = "${pname} %f";

There's another package, `pdfstudio`, which can built with exactly the same configuration file, except for `${pname}` and the url. So using `${pname}` makes it much easier to maintain.
