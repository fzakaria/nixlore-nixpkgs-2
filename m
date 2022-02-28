From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 05:26:47 +0000
Message-ID: <162063.c1053904359@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1053904359
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin
> multiple files for a block

oh, I didn't realize the syntax also allowed multiple files on different lines before the block opening bracket. Since both appear to work do you see a reason we should switch to that, or is the current behaviour good for you?

> Another option would be to add the option of writing all the parameters to the very top of the configuration, which are used by default. The parameters specified below in the file overwrite the upper parameters.

I updated `services.logrotate.extraConfig` to add lines at top of the file instead of at bottom of the file in an earlier PR for this reason ( #159187 ), so you might want to try again. With this PR the new way of doing it is with the `services.logrotate.settings` attrset, which will also appear at the ~bottom~ top! top I meant top.
`services.logrotate.paths` have a priority attribute to control order in the file which would be interesting to somehow apply to settings instead of just going for the start of the file, but unfortunately I don't see how without making it annoying to use (e.g. making settings an attrset of attrsets with settings + priority); I think it's simpler just going for the top
