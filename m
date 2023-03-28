From: "tksldk" <tksldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] curl: fix noproxy tailmatch issue
Date: Tue, 28 Mar 2023 18:08:25 +0000
Message-ID: <222919.rc1150990172@nixpkgs.nixlore.dev>
In-Reply-To: <222919.rc1148571986@nixpkgs.nixlore.dev>
References: <222919@nixpkgs.nixlore.dev> <222919.rc1148571986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222919#discussion_r1150990172
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/7.85.0-noproxy-tailmatch.patch b/pkgs/tools/networking/curl/7.85.0-noproxy-tailmatch.patch
> @@ -0,0 +1,206 @@
> [...]
> +@@ -86,6 +86,7 @@ UNITTEST_START
> +     { "example.com", "localhost,example.com,.example.de", TRUE},
> +     { "example.com.", "localhost,example.com,.example.de", TRUE},
> +     { "nexample.com", "localhost,example.com,.example.de", FALSE},
> ++    { "www.example.com", "localhost,example.com,.example.de", TRUE},
> +     { "foobar", "barfoo", FALSE},
> +     { "foobar", "foobar", TRUE},
> +     { "192.168.0.1", "foobar", FALSE},

Thank you @mweinelt, I will use this patchset and update the PR
