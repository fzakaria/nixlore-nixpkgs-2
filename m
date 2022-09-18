From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana: provision data in YAML
Date: Sun, 18 Sep 2022 10:05:28 +0000
Message-ID: <191464.c1250235066@nixpkgs.nixlore.dev>
In-Reply-To: <191464@nixpkgs.nixlore.dev>
References: <191464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191464#issuecomment-1250235066
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put out a draft PR at #191768, currently only the dashboard provisioning is done. I went with the "`services.grafana.provision.dashboards`still works, but `services.grafana.provision.dashboards.settings` or `services.grafana.provision.dashboards.path` is preferred" approach. It should be fully backwards compatible.

I think the approach itself is scalable. The NixOS Grafana module is pretty well-written, and the provision types are very similar to each other, so if the dashboard example works, then every other provision type should work as well. One downside is that the module became a lot less clean, but I don't think it's avoidable while preserving backwards compatibility, or I don't have enough skill to tell how to refactor it more elegantly.

Do you mind taking a look?
