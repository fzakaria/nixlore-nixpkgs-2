From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Tue, 07 Nov 2023 14:19:06 +0000
Message-ID: <160346.c1798621424@nixpkgs.nixlore.dev>
In-Reply-To: <160346@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#issuecomment-1798621424
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved things around a bit, this is breaking for everyone who already packaged custom things downstream. cc @SuperSandro2000 @raboof 

Mostly I moved things out of passthru and renamed things for more brevity. The naming is totally up for bikeshedding.

- `buildHomeAssistantComponent`, the builder for custom components is now at top-level
- The package sets for `homeAssistantLovelaceModules` and `homeAssistantComponents` have moved to to-level
- Added a remark for out-of-tree packages to use `home-assistant.python` to not introduce package version conflicts in the python environment.
