From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tart: init at 1.6.0
Date: Fri, 16 Jun 2023 03:26:27 +0000
Message-ID: <237895.c1594034765@nixpkgs.nixlore.dev>
In-Reply-To: <237895@nixpkgs.nixlore.dev>
References: <237895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237895#issuecomment-1594034765
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for reviving this PR. I found later on that I had an external dependency that was installed outside of nix that probably would need to be included too https://github.com/cirruslabs/softnet

~~Softnet looks like it requires a `setuid`-bit which usually makes things more complicated. On NixOS this is usually done with a module that creates a wrapper program (`security.wrappers.<name>.setuid`) but I'm not sure if there's a nix-darwin equivalent. The most generic way would probably to have the user install it outside nix as you had before.~~

EDIT: apologies looks like I was wrong and it can also work with passwordless-sudo 👍
