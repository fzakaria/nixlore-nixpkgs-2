From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid user doesn't get dataset permissions
Date: Thu, 17 Feb 2022 01:51:23 +0000
Message-ID: <160403.c1042487964@nixpkgs.nixlore.dev>
In-Reply-To: <160403@nixpkgs.nixlore.dev>
References: <160403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160403#issuecomment-1042487964
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a12l `zfs allow` is only done when the service is starting, and then `zfs unallow` is done when the service is stopping, therefore you should only see the modified permissions during the time the service is running.

FYI, I've a related [PR ready for review that enables DynamicUser= on those services](https://github.com/NixOS/nixpkgs/pull/147559).
