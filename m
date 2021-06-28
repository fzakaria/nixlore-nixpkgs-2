From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound service broken
Date: Mon, 28 Jun 2021 06:42:19 +0000
Message-ID: <128463.c869404841@nixpkgs.nixlore.dev>
In-Reply-To: <128463@nixpkgs.nixlore.dev>
References: <128463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128463#issuecomment-869404841
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd notify uses abstract sockets, which is not affected by chroot. Only ipc namespaces would be an issue: https://www.freedesktop.org/software/systemd/man/sd_notify.html
