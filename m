From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Allow passing curl options with spaces
Date: Fri, 18 Mar 2022 19:47:19 +0000
Message-ID: <164662.c1072748773@nixpkgs.nixlore.dev>
In-Reply-To: <164662@nixpkgs.nixlore.dev>
References: <164662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164662#issuecomment-1072748773
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it wasn't entirely backwards compatible before. But now it is, but I had to introduce a separate `curlOptsList` argument. Now `curlOpts` expects a string and `curlOptsList` expects a list. If a list is passed to `curlOpts`, it falls back to the old behavior, but gives this deprecation warning:

```
trace: warning: fetchurl for http_browser_request_headers.php: curlOpts is a list
  ([ "-s" "-H" "Hello: Header" ]), which is not supported anymore.
- If you wish to get the same effect as previously, for elements with spaces (even
  if escaped) to expand to multiple curl arguments, use a string argument instead:
  curlOpts = "-s -H Hello: Header";
- If you wish for the arguments to be passed to curl directly, without involving bash,
  use curlOptsList instead:
  curlOptsList = [ "-s" "-H" "Hello: Header" ];
```
