From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: update outdated patch link
Date: Fri, 09 Jun 2023 01:40:13 +0000
Message-ID: <236764.rc1223735473@nixpkgs.nixlore.dev>
In-Reply-To: <236764.patch.450f033b012d@nixpkgs.nixlore.dev>
References: <236764@nixpkgs.nixlore.dev> <236764.patch.450f033b012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236764#discussion_r1223735473
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -49,8 +49,8 @@ in {
>      (fetchpatch {
>        name = "CVE-2020-35492.patch";
>        includes = [ "src/cairo-image-compositor.c" ];
> -      url = "https://github.com/freedesktop/cairo/commit/78266cc8c0f7a595cfe8f3b694bfb9bcc3700b38.patch";
> -      sha256 = "048nzfz7rkgqb9xs0dfs56qdw7ckkxr87nbj3p0qziqdq4nb6wki";
> +      url = "https://gitlab.freedesktop.org/cairo/cairo/commit/78266cc8c0f7a595cfe8f3b694bfb9bcc3700b38.patch";

The legacy routes [are still there for now](https://gitlab.com/gitlab-org/gitlab/-/merge_requests/121555) but we probably shouldn't use them anymore...

```suggestion
      url = "https://gitlab.freedesktop.org/cairo/cairo/-/commit/78266cc8c0f7a595cfe8f3b694bfb9bcc3700b38.patch";
```

Edit: Hmmm, looks like this is not the only url that uses the legacy routes, I guess I won't block this then, hopefully things won't go live (again) in 17.0 :upside_down_face:
