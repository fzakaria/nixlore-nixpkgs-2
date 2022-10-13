From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 13 Oct 2022 09:31:00 +0000
Message-ID: <192285.c1277312523@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1277312523
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kloenk, do you think that adjusting the socket permissions in `ExecStartPost` (see `socketScript`) is reasonable or would you rather patch Akkoma to set them?

Doing it in `ExecStartPost` sounds very reasonable to me, as I did not find a way to patch rancher (the underlying lib) to create the proper permission on the socket/use systemd socket. So I think the script is the better way to do it.
