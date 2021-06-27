From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitlab.enable causes `PostgreSQL >=12 is required to run GitLab 14.`
Date: Sun, 27 Jun 2021 13:37:04 +0000
Message-ID: <128304.c869164274@nixpkgs.nixlore.dev>
In-Reply-To: <128304@nixpkgs.nixlore.dev>
References: <128304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128304#issuecomment-869164274
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, this is on purpose. The default postgres version depends on your `system.stateVersion`. If your postgres version is too old, you need to update it manually by migrating state to the new version (see [here](https://nixos.org/manual/nixos/stable/index.html#module-services-postgres-upgrading)).
Changing the postgres version automatically would break other applications that had their state saved in postgres prior to enabling GitLab.
