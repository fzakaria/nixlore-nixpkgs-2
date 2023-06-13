From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Tue, 13 Jun 2023 08:18:51 +0000
Message-ID: <222536.c1588787168@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1588787168
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now implement all your options using that instead of directly writing strings into the config file (especially those you just set to a static value like the logger ones).

And if you want to reduce maintenance cost, I suggest removing some of those options that are only used to add a single value to the file, like apIsolate, and have users write settings.ap_isolate = true instead. Of course, the trade-off is documentation.

Is there an actual *concrete case* where this currently won't work? I would argue any potential option that may be added in the future which doesn't conform to the generated format isn't enough to justify not fully using settings for everything right now and adapting it when it happens, because it seems very unlikely. The module has to be changed either way when hostapd updates and someone wants to use that option.

Especially since right now you already have exact same situation, you just special-cased a lot more than is necessary which could just be set with the general settings option.

(I see @mweinelt has already said something very similar in the first comment)
