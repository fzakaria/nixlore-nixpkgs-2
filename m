From: "buehlefs" <buehlefs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi: Enable wayland support
Date: Tue, 15 Feb 2022 21:56:15 +0000
Message-ID: <126652.c1040835371@nixpkgs.nixlore.dev>
In-Reply-To: <126652@nixpkgs.nixlore.dev>
References: <126652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126652#issuecomment-1040835371
X-GitHub-Login: buehlefs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time of writing this issue vivaldi was only running as x11 app and not as native wayland. Using the cmd flags to run as wayland window crashed immediately without the `libglvnd` library. That is why this issue is about general wayland support and not just screen sharing (but we could split it up into two issues).
The pipewire dependency was needed to get screensharing to work independently from whether the window was rendered through wayland or x11. But I am not sure if my suggested changes would still work.

Streamlining all chromium based browsers should be the way to go as they should have near identical dependencies. Though all chromium browsers would need to have compatible chromium versions for them to share all dependencies. There should at least be some process that triggers updates to other chromium based browsers on changes to the dependecies in one chromium package. Maybe a collectively maintained package template from which every package derives could work?
