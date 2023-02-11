From: "sonnyp" <sonnyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Sat, 11 Feb 2023 11:51:11 +0000
Message-ID: <208866.c1426708429@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#issuecomment-1426708429
X-GitHub-Login: sonnyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workench author here.

I appreciate people being interested in Workbench but I **really** don't think it's a good idea to package Workbench

https://github.com/sonnyp/Workbench#packaging

> Please do not attempt to package Workbench any other way than as a Flatpak application.
> It is unsupported and may put users at risk.

There are 2 main issues

1. Workbench allows arbitrary code execution (paste and run). This might become even more of an issue in non-sandbox env with https://github.com/sonnyp/Workbench/issues/181 which will allow "Run in Workbench" on the Web.
 
2. Workbench Library increasingly relies on a specific GNOME Platform - demos and examples will keep breaking

Maybe the warning isn't visible enough? Perhaps I should exit with an error if not running in a sandbox.

WDYT?
