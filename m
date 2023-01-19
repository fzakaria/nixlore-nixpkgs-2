From: "ngasull" <ngasull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd: option to inhibit PAM rule creation
Date: Thu, 19 Jan 2023 11:39:57 +0000
Message-ID: <107320.c1396841872@nixpkgs.nixlore.dev>
In-Reply-To: <107320@nixpkgs.nixlore.dev>
References: <107320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107320#issuecomment-1396841872
X-GitHub-Login: ngasull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a great initiative. There can be many cases where `fprintd` could be installed without enabling it globally. One may be only interested in installing the drivers without enabling auth for every service.

For instance in my case :

- I enabled `fprintd` for [Webauthn](https://developer.mozilla.org/en-US/docs/Web/API/Web_Authentication_API) (even though it didn't happen to work :D)
- I faced weird bugs on login with SDDM (requires password + fingerprint but displays no message about fingerprint, thus freezing the UI)
- `sudo` asked me for fingerprint, which was surprising but I didn't really ask.

Please note that the [mentioned related PR](https://github.com/NixOS/nixpkgs/pull/105319) has been closed because too complex, whereas this one is very simple, selective, and backwards compatible (assuming fixed conflicts). Any chance to give it a look? :)
