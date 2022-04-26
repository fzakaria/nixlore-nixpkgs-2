From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Allow passing curl options with spaces
Date: Tue, 26 Apr 2022 19:06:47 +0000
Message-ID: <164662.c1110151135@nixpkgs.nixlore.dev>
In-Reply-To: <164662@nixpkgs.nixlore.dev>
References: <164662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164662#issuecomment-1110151135
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some minor improvements to the error message, it now looks like
```
trace: warning: fetchurl for https://httpbin.org/headers: curlOpts is a list ([ "-s" "-H" "Hello: Test '\" <- these are some quotes" ]), which is not supported anymore.
- If you wish to get the same effect as before, for elements with spaces (even if escaped) to expand to multiple curl arguments, use a string argument instead:
  curlOpts = "-s -H Hello: Test '\" <- these are some quotes";
- If you wish for each list element to be passed as a separate curl argument, allowing arguments to contain spaces, use curlOptsList instead:
  curlOptsList = [ "-s" "-H" "Hello: Test '\" <- these are some quotes" ];
```
I'll merge this PR soon if there are no complaints :)
