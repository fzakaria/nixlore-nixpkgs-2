From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 24 Jan 2022 17:30:59 +0000
Message-ID: <102547.c1020357567@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1020357567
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [coupled streams examples](https://gitlab.freedesktop.org/pipewire/pipewire/-/wikis/Virtual-Devices#coupled-streams) mention that you can specify and `args."capture.props"."node.target"` and `args."capture.props"."audio.position"`, not sure if that is aliased to `args."sink.props".*`.

pipewire (or its default "session manager", I guess?) already finds _some_ devices to link to, just not the right ones when the computer is docked (not that I can blame it, given that it has to choose from 3 microphones and like 4 or 5 outputs), and also it would be great if one could say something like "when this [source0, sink0] pair is available, set default input & output to the pair and wire up echo cancellation appropriately, otherwise do all that with [source1, sink1]".  looks like I need to switch to wireplumber and write some lua?

[ &lt;rant&gt;am I crazy?  do I want something esoteric here?  echo cancelling should be the brainless _default_ on a modern desktop -- just do it between the default source and sink, and only when the microphone is in use (why waste CPU otherwise), that's it.  argh&lt;/rant&gt;.  but yeah, where would all the fun be then. :) ]

> I'm doing that with a filter-chain service running rnnoise and it's working great: [#102547 (comment)](https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-953765041)

what motivated bringing up a separate service?  I must be still missing something basic.
