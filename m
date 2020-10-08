From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GitLab 13.0.14 -> 13.6.0
Date: Thu, 08 Oct 2020 22:52:19 +0000
Message-ID: <99116.c705863774@nixpkgs.nixlore.dev>
In-Reply-To: <99116@nixpkgs.nixlore.dev>
References: <99116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99116#issuecomment-705863774
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating from 13.0.14 I had to clean `/var/gitlab/state/config` and possibly `/run/gitlab/shell-config.yml` and run `systemd-tmpfiles --create` again, otherwise the secrets would be out of sync and every push would return a 401 unauthorized. It seems to work fine now, but it would be good to make sure the upgrade path works without manual intervention.
