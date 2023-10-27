From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: ignore redundant fallbackToPassword (systemd-initrd)
Date: Fri, 27 Oct 2023 20:13:56 +0000
Message-ID: <195758.c1783454205@nixpkgs.nixlore.dev>
In-Reply-To: <195758@nixpkgs.nixlore.dev>
References: <195758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195758#issuecomment-1783454205
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens The assert does something useful. It isn't *implemented* the best way, but it's useful. `fallbackToPassword` would only be true if a user set it to true. This assertion informs the user that this is not a valid way to configure nixos when using systemd initrd. There are two ways to fix this, and this PR is neither of them. 1) Change the assertion to check whether the option was set at all, rather than checking it's value. 2) Actually implement the option, conditionally using the `headless` crypttab option, and deciding on a reasonable default.
