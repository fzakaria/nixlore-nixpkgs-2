From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Fix working directory in documentation
Date: Fri, 11 Aug 2023 18:28:58 +0000
Message-ID: <248554.c1675200802@nixpkgs.nixlore.dev>
In-Reply-To: <248554@nixpkgs.nixlore.dev>
References: <248554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248554#issuecomment-1675200802
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The working directory is inherited by all child process, so whatever is invoked by the script may accidentally use `/etc/nix`. Not ideal, but could be acceptable as I don't know the implications of the alternative, which is to pass more paths explicitly. Would that be a breaking change?
If not, I'd prefer for this to use explicit arguments instead of inherited "globals" like working directory or the process environment.
