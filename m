From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add patches for CVE-2021-22876, CVE-2021-22890
Date: Fri, 02 Apr 2021 17:36:42 +0000
Message-ID: <118343.rc606341645@nixpkgs.nixlore.dev>
In-Reply-To: <118343.rc606339763@nixpkgs.nixlore.dev>
References: <118343@nixpkgs.nixlore.dev> <118343.rc606339763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118343#discussion_r606341645
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/7.74.0-CVE-2021-22876.patch b/pkgs/tools/networking/curl/7.74.0-CVE-2021-22876.patch
> @@ -0,0 +1,139 @@
> [...]
> ++        if(!uc)
> ++          uc = curl_url_set(u, CURLUPART_FRAGMENT, NULL, 0);
> ++        if(!uc)
> ++          uc = curl_url_set(u, CURLUPART_USER, NULL, 0);
> ++        if(!uc)
> ++          uc = curl_url_set(u, CURLUPART_PASSWORD, NULL, 0);
> ++        if(!uc)
> ++          uc = curl_url_get(u, CURLUPART_URL, &referer, 0);

Note the re-assignment of `uc`. This is basically "fail early if any of these commands returns zero" but allows the return value to be consumed later.
