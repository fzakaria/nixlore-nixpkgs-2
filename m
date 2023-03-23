From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: show supported and requested platforms when check meta fails
Date: Thu, 23 Mar 2023 20:16:59 +0000
Message-ID: <213780.c1481837338@nixpkgs.nixlore.dev>
In-Reply-To: <213780@nixpkgs.nixlore.dev>
References: <213780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213780#issuecomment-1481837338
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We won't reach the failure case if something doesn't have `meta` or `meta.platforms`, since it will then build on all platforms. Well, unless `meta.badPlatforms` is defined, as in #222777...

Also, platforms in `meta.badPlatforms` should be removed from the output.
