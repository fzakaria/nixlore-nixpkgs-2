From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: change systemd network target
Date: Sat, 24 Apr 2021 10:49:51 +0000
Message-ID: <120309.c826073929@nixpkgs.nixlore.dev>
In-Reply-To: <120309@nixpkgs.nixlore.dev>
References: <120309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120309#issuecomment-826073929
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant's `PlatformNotReady` should retrigger the integration setup if there is a network issue, e.g., no uplink. Integrations that do polling (e.g., most `weather` integration or others that are getting their data from third-party webservices) might have outdated data for a while, depending on their update interval (The default interval is 30 s but integration are allowed to override this. Thus, in a worst case scenario for several hours).

From my point of the startup should be as fast as possible as you want to be able to control your devices. But use cases are different :wink:
