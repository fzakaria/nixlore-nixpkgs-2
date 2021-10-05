From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-python from unstable cannot be built due to too new lttng-ust
Date: Tue, 05 Oct 2021 00:13:16 +0000
Message-ID: <137314.c933952651@nixpkgs.nixlore.dev>
In-Reply-To: <137314@nixpkgs.nixlore.dev>
References: <137314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137314#issuecomment-933952651
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the `lttng-ust` front, the so name bump was apparently really intended and not a error as can be seen at <https://github.com/lttng/lttng-ust/commit/05e8ff1f80c9a6dcd7db559c7a39b4c46e85e2a7>.

Here's what I think we should be doing (please correct me if I am wrong):

1. See if updating the extension to latest fixes the issue.
2. If not, open a bug in the extension's tracker that they should update to latest `lttng-ust`.
3. In the meantime, re-introduce the previous version of the lib as `lttng-ust-2-10` referring to the derivation from previous commit (before ab2501bd171f2c930ebd3f3bf6b6a1a228477a08 that broke us).
4. Explicitly assign the extension's lttng-ust dependency to previous version (e.g.: `lttng-ust = lttng-ust-2-10;`) at `callPackage` site.
