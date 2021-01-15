From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Docker plugin support
Date: Fri, 15 Jan 2021 14:07:25 +0000
Message-ID: <109372.c760961734@nixpkgs.nixlore.dev>
In-Reply-To: <109372@nixpkgs.nixlore.dev>
References: <109372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109372#issuecomment-760961734
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A plugin is a process running on the same or a different host as the docker daemon, which registers itself by placing a file on the same docker host in one of the plugin directories described in Plugin discovery.

> Plugins can run inside or outside containers. Currently running them outside containers is recommended.

 -- https://docs.docker.com/engine/extend/plugin_api/

Yet, this page describes a format that looks an awful lot like a docker image config https://docs.docker.com/engine/extend/config/

It isn't clear to me what dockerTools should do, if anything, to support this. However, I don't think that we need dockerTools, because plugins are recommended to run outside of containers anyway. We have the right infrastructure to do it that way.

Plugins support can be split up into
 - conventional systemd services that create a socket in the appropriate location for dockerd to find. See https://docs.docker.com/engine/extend/plugin_api/#systemd-socket-activation (but also consider a `Requires` relation?)
 - plugins that run locally in docker (not a priority? I may be wrong)
 - plugins that run remotely, requiring the installation of a [`.json` file](https://docs.docker.com/engine/extend/plugin_api/#plugin-discovery) (or `.spec` although that seems to be a less powerful `.json`?)
