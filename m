From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: remove opencv to improve build time
Date: Fri, 09 Jun 2023 10:19:50 +0000
Message-ID: <235481.c1584339149@nixpkgs.nixlore.dev>
In-Reply-To: <235481@nixpkgs.nixlore.dev>
References: <235481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235481#issuecomment-1584339149
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GenericNerdyUsername @lilyinstarlight thank you both a lot for moving this forward! These non-scicomp rebuilds have been a very annoying issue

> is this waiting on something from the CUDA team or should I just go ahead and merge this

I was hoping to get a nixpkgs-review report on this, just to have a reference to look back to. Have been running one in the background, but I doubt it'll finish before tomorrow. I'd rather wait, but do go ahead and merge if you prefer to move faster

> I feel like it would make sense for libreoffice and such to not depend on opencv at all, cuda or no cuda,

👍🏻 didn't mean to imply otherwise! In fact (leaving these comments for passers by looking at this PR later), the hope for grafting is that toggling opencv support in gst plugins or cuda support in opencv mustn't affect the libreoffice builder's output at all, except for the references: if libreoffice links gstreamer stuff as a shared library, and gstreamer stuff links opencv as a shared library, then it should be perfectly safe to build and cache just one variant of libreoffice, then fork outputs and rewrite the references to gst-plugins-bad when global cudaSupport is enabled. I hope eventually we could start doing that, but until then just the switching of the opencv plugin off seems to be a good move
