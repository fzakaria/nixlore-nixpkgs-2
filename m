From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Thu, 23 Feb 2023 13:05:15 +0000
Message-ID: <215750.r1311254765@nixpkgs.nixlore.dev>
In-Reply-To: <215750@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#pullrequestreview-1311254765
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[Fixup](https://github.com/erikarvstedt/nixpkgs/commits/fix-paperless-ea).

- Fetch with:
  ```bash
  git fetch https://github.com/erikarvstedt/nixpkgs fix-paperless-ea
  ```

- Description:
  Use `defaultServiceConfig` for systemd hardening, which uses `TemporaryFileSystem` instead of `ProtectSystem` to restrict filesystem access.
  This method allows setting `paperless.user` to an existing real user, which is a use case required by the original author (@Flakebi).
  This was broken by the previous hardening setting.

### Systemd sandboxing behavior
@puppe, you added this code comment regarding service sandboxing:
> but even with the '+' prefix, some restrictions were still applied to the download script.
> Those restrictions prevented the script from downloading any data. This might be a bug in systemd

This is expected behavior. The '+' prefix just sets the process user to `root`, but all namespace related settings are unchanged.
Anyways, using a dedicated service is cleaner, particularly in case of offline deployments.
