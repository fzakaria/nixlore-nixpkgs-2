From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: 8.1.6 -> 8.2.3, fix CVE-2021-41174, enable `buildGo117Module`
Date: Thu, 04 Nov 2021 09:52:20 +0000
Message-ID: <144588.c960603995@nixpkgs.nixlore.dev>
In-Reply-To: <144588@nixpkgs.nixlore.dev>
References: <144588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144588#issuecomment-960603995
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So uh, I just uncommented go's `badPlatforms = [ "x86_64-darwin" ]` and it built for me without any problems on x86_64-darwin. Checked out this PR, reenabled grafana on darwin and it builds too. Does go completely do its own thing and not care about our stdenv deployment target, and instead only depend on a minimum host OS version? Maybe the whole go 1.17 issue was a nothingburger.

Anyway it's past my bedtime. Please someone tell me if I'm hallucinating here.
