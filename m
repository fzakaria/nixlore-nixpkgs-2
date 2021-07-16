From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: relative path console.font no longer applied
Date: Fri, 16 Jul 2021 19:09:41 +0000
Message-ID: <130377.c881658958@nixpkgs.nixlore.dev>
In-Reply-To: <130377@nixpkgs.nixlore.dev>
References: <130377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130377#issuecomment-881658958
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you're right: consoleEnv is only used in the initrd. When `earlySetup` is true, the font is getting set, but the change is lost later when udev starts `systemd-vconsole-setup`. What's strange is that on my machines (with `earlySetup`) I never had this issue.
