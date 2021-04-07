From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gitlab: Introduce automatic backups
Date: Wed, 07 Apr 2021 07:14:09 +0000
Message-ID: <114362.c814666127@nixpkgs.nixlore.dev>
In-Reply-To: <114362@nixpkgs.nixlore.dev>
References: <114362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114362#issuecomment-814666127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks backups for anyone who doesn't want to use the integrated upload:
```
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: Creating backup archive: dump_gitlab_backup.tar ... done
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: rake aborted!
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: Settingslogic::MissingSetting: Missing setting 'remote_directory' in /var/gitlab/state/config/gitlab.yml
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: /nix/store/r5rim2b64fifs0gbj72hkpsgr1vnnjdr-ruby2.7.2-settingslogic-2.0.9/lib/ruby/gems/2.7.0/gems/settingslogic-2.0.9/lib/settingslogic.rb:189:in `missing_key'
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: (eval):3:in `remote_directory'
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: /nix/store/ri77ljjqlm6fglh04sqn4dxfgf5swfcj-gitlab-ee-13.9.4/share/gitlab/lib/backup/manager.rb:215:in `remote_directory'
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: /nix/store/ri77ljjqlm6fglh04sqn4dxfgf5swfcj-gitlab-ee-13.9.4/share/gitlab/lib/backup/manager.rb:42:in `upload'
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: /nix/store/ri77ljjqlm6fglh04sqn4dxfgf5swfcj-gitlab-ee-13.9.4/share/gitlab/lib/tasks/gitlab/backup.rake:28:in `block (3 levels) in <top (required)>'
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: /nix/store/7sqd6dwq631njkalprvzgz6773z2iwb1-gitlab-env-13.9.4/lib/ruby/gems/2.7.0/gems/rake-13.0.3/exe/rake:27:in `<top (required)>'
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: Tasks: TOP => gitlab:backup:create
Apr 07 07:03:33 lab restic-backups-gitlab-pre-start[12834]: (See full trace by running task with --trace)
```
