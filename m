From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `interception-tools` service no longer working
Date: Sat, 12 Jun 2021 22:02:35 +0000
Message-ID: <126681.c860118909@nixpkgs.nixlore.dev>
In-Reply-To: <126681@nixpkgs.nixlore.dev>
References: <126681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126681#issuecomment-860118909
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this as well when updating my system today... to be honest, I think the proper fix here is to require explicit paths in the udevmon config (as in what you're doing for now), so that there's clear references to the dependencies as well. The current config doesn't strike me as very NixOS-y.

I think moving to explicit full paths to binaries would also let us get rid of the `plugins` config option, since it's only used for putting things in the PATH of udevmon.  However, it would break backwards compatibility somewhat, in particular it'd make it pointless to handle the case of passing a path to a YAML file for the `udevmonConfig` option, and it'd also break the module for people setting `plugins` + relying on referencing binaries by name in the yaml config.

On the upside... I think this is a good opportunity to switch the interception-tools module over to an [RFC 42-style `settings` option][1] with structured configuration that gets serialized to YAML, especially if we somewhat break backwards compatibility either way.  Thoughts?

[1]: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
