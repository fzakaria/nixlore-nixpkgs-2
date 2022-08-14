From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sun, 14 Aug 2022 13:23:17 +0000
Message-ID: <161805.c1214377089@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1214377089
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line from your output is a bit weird:

> `Aug 14 16:34:30 yuna outline-start[1011723]: {"level":"warn","message":"Command failed: yarn sequelize db:migrate:status --env=production-ssl-disabled\nwarning Skipping preferred cache folder \"/var/empty/.cache/yarn\" because it is not writable.\nwarning Selected the next writable cache folder in the list, will be \"/tmp/.yarn-cache-995\".\nerror Command \"sequelize\" not found.\n"}`

Why is it running Sequelize through Yarn? There should be a wrapper that runs inside Outline's Node environment…

*Edit:* Found it. This should be the cause: https://github.com/outline/outline/blob/6fe4b1cba19cb884f4d2c38ba0232d9d5eb8f485/server/utils/startup.ts#L10-L14
