From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to realize renderer of type 'GskGLRenderer' for surface 'GdkWaylandToplevel' on non-NixOS systems
Date: Wed, 11 Sep 2024 16:59:52 +0000
Message-ID: <244459.c2344206607@nixpkgs.nixlore.dev>
In-Reply-To: <244459@nixpkgs.nixlore.dev>
References: <244459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244459#issuecomment-2344206607
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, copy-pasting the comment here:

> @jcollie:  I think that something has changed on NixOS Unstable where binaries compiled with older versions of NixOS no longer work. Ghostty is by default built against NixOS 23.05. To build Ghostty against NixOS Unstable you'll need to add something like this to your configuration:
> 
> ghostty = {
>   url = "git+ssh://git@github.com/ghostty-org/ghostty";
>   inputs.nixpkgs-stable.follows = "nixpkgs-unstable";
>   inputs.nixpkgs-unstable.follows = "nixpkgs-unstable";
> }
