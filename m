From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 07 Feb 2021 20:47:19 +0000
Message-ID: <109561.c774757802@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-774757802
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I set this up? This is my configuration:
> 
> ```nix
>   services.matrix-dendrite = {
>     enable = true;
>     httpPort = 8008;
>     settings.global.server_name = "60228.dev";
>   };
> ```
> 
> However, it just hangs:
> 
> ```
> Feb 07 15:37:12 leoservices systemd[1]: Starting Dendrite Matrix homeserver...
> Feb 07 15:37:12 leoservices matrix-dendrite-start[8042]: time="2021-02-07T20:37:12.096054550Z" level=info msg="Dendrite version 0.3.5" func="NewBaseDendrite\n\t" >
> Feb 07 15:37:12 leoservices matrix-dendrite-start[8042]: time="2021-02-07T20:37:12.112974947Z" level=info msg="Starting external Monolith listener on :8008" func=>
> Feb 07 15:38:42 leoservices systemd[1]: matrix-dendrite.service: start operation timed out. Terminating.
> Feb 07 15:38:42 leoservices systemd[1]: matrix-dendrite.service: Failed with result 'timeout'.
> Feb 07 15:38:42 leoservices systemd[1]: Failed to start Dendrite Matrix homeserver.
> Feb 07 15:38:42 leoservices systemd[1]: matrix-dendrite.service: Scheduled restart job, restart counter is at 7.
> Feb 07 15:38:42 leoservices systemd[1]: Stopped Dendrite Matrix homeserver.
> Feb 07 15:38:42 leoservices systemd[1]: Starting Dendrite Matrix homeserver...
> Feb 07 15:38:42 leoservices matrix-dendrite-start[8141]: time="2021-02-07T20:38:42.602952054Z" level=info msg="Dendrite version 0.3.5" func="NewBaseDendrite\n\t" >
> Feb 07 15:38:42 leoservices matrix-dendrite-start[8141]: time="2021-02-07T20:38:42.621508853Z" level=info msg="Starting external Monolith listener on :8008" func=>
> Feb 07 15:40:12 leoservices systemd[1]: matrix-dendrite.service: start operation timed out. Terminating.
> Feb 07 15:40:12 leoservices systemd[1]: matrix-dendrite.service: Failed with result 'timeout'.
> Feb 07 15:40:12 leoservices systemd[1]: Failed to start Dendrite Matrix homeserver.
> Feb 07 15:40:13 leoservices systemd[1]: matrix-dendrite.service: Scheduled restart job, restart counter is at 8.
> Feb 07 15:40:13 leoservices systemd[1]: Stopped Dendrite Matrix homeserver.
> Feb 07 15:40:13 leoservices systemd[1]: Starting Dendrite Matrix homeserver...
> Feb 07 15:40:13 leoservices matrix-dendrite-start[8247]: time="2021-02-07T20:40:13.096367083Z" level=info msg="Dendrite version 0.3.5" func="NewBaseDendrite\n\t" >
> Feb 07 15:40:13 leoservices matrix-dendrite-start[8247]: time="2021-02-07T20:40:13.118697969Z" level=info msg="Starting external Monolith listener on :8008" func=>
> ```
> 
> All requests made during this period result in a 404. I suppose this might be because I'm using this package and module on top of an older nixpkgs, but this seems like a pretty weird symptom if that's the root cause.

That's not hanging, that's the correct start message. You probably also want to set 

`client_api.registration_disabled = false`
