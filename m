From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service fails to build in pure evaluation mode (e.g. with flakes)
Date: Wed, 07 Apr 2021 14:03:58 +0000
Message-ID: <111076.c814941883@nixpkgs.nixlore.dev>
In-Reply-To: <111076@nixpkgs.nixlore.dev>
References: <111076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111076#issuecomment-814941883
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a config.json even necessary? The [mattermost docs](https://docs.mattermost.com/administration/config-settings.html#environment-variables) say you can just use env vars:

- Find the setting in config.json. In this case, ServiceSettings.SiteURL.
- Add MM_ to the beginning and convert all characters to uppercase and replace the . with _. For example, MM_SERVICESETTINGS_SITEURL.
- The setting becomes export MM_SERVICESETTINGS_SITEURL="http://example.com".

Maybe it's simpler to just set the env vars in the systemd service and skip the config.json alltogether?
