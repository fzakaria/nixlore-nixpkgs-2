From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make epmd optionnal with Pleroma service
Date: Thu, 09 Sep 2021 12:35:50 +0000
Message-ID: <136405.c916051897@nixpkgs.nixlore.dev>
In-Reply-To: <136405@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405#issuecomment-916051897
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested my fix with the vm-args, and it doesn't work.

so at this point. here is where we are:
- I think the PR should just add the `service.epmd.enable = true;` and a `after = [ "epmd.socket" ];` and a `wants = [ "epmd.socket" ];`
- this will make epmd already started when the service starts and therefore it will depend on the epmd service.
- The caveats with this approach are
    - services previously started without this will need to explicitely kill the epmd started by the beam
    - epmd by default listens on ipv6, so people need ipv6 enabled (there is already an assertion for that, so there will be no runtime error, just that nixos will complain if ipv6 is disabled)
