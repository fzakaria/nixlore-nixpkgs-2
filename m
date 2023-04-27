From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx 1.13. on unstable branch not working on stable
Date: Thu, 27 Apr 2023 08:48:11 +0000
Message-ID: <228415.c1525158172@nixpkgs.nixlore.dev>
In-Reply-To: <228415@nixpkgs.nixlore.dev>
References: <228415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228415#issuecomment-1525158172
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paperless 1.10 switched to celery as a task scheduler, that's why the old queue runner commands (aka. qcluster) aren't available anymore, causing your error. This was fixed for nixpkgs unstable in #207754, but not backported to 22.11.

To get paperless working you could either downgrade (tho you'd probably need to restore the database from a backup, I don't know how well rolling the db migrations back via `manage.py` works) paperless to the version in 22.11. Alternatively you could try to somehow use the module from unstable (mixture of `disabledModules = [ "services/misc/paperless.nix" ];` and either `fetchurl` or just copy & paste). But I don't know if maybe other modules have changed their interfaces or anything else causing either build- or runtime problems. So try at your own risk and have a backup ready! The easiest and guaranteed working option would be to either switch to unstable entirely or wait the roughly 6 weeks or so and then switch to 23.05.
