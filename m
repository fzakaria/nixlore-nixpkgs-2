From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vhs: fails to run chromium when running readme demo
Date: Thu, 19 Jan 2023 16:30:33 +0000
Message-ID: <208002.c1397261362@nixpkgs.nixlore.dev>
In-Reply-To: <208002@nixpkgs.nixlore.dev>
References: <208002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208002#issuecomment-1397261362
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the fix might be to include `chromium` as a dependency and ensure that `go-rod` looks for the `chromium` binary in the same place nix installs it (i.e. it is located in the `PATH` as chromium):

https://github.com/go-rod/rod/blob/cc9664ff1b3f265e2e51a8b1fbb7ec324ded3a35/lib/launcher/browser.go#L310-L340
