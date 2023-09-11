From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/typesense: init at 0.24.1
Date: Mon, 11 Sep 2023 18:34:33 +0000
Message-ID: <244233.c1714388714@nixpkgs.nixlore.dev>
In-Reply-To: <244233@nixpkgs.nixlore.dev>
References: <244233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244233#issuecomment-1714388714
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @oddlama thanks a lot for this!
a couple of suggestions:
-  for the apiKeyFile, would be to use LoadCredential and `${pkgs.systemd}/bin/systemd-creds cat` to populate 
- upstream has a systemd service file (maybe it was added recently). that adds 2 parameters not present here that might be useful https://github.com/typesense/typesense/blob/main/debian-pkg/typesense-server/etc/systemd/system/typesense-server.service (LimitNOFILE=64000
LimitMEMLOCK=infinity) . They use Require as well on top of After (I know using require is debatable, so feel free to skip if you disagree, I don't think this option is worth fighting for).

Also one question, why did you set the Group and the permission for the state directory to 0700 ? I understand why you would set user, in order to be able to `sudo su` and restore a backup, but I don't understand what group provides additional to that ?

last but not least, those are all detail and none of them are urgent/mandatory, so feel free to skip if you don't have the time.
(I'd be happy to be pinged for future updates on typesense if you are looking for more reviewers).
