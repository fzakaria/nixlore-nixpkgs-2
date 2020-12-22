From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: manually activate dlm.service
Date: Tue, 22 Dec 2020 10:37:52 +0000
Message-ID: <107294.c749474117@nixpkgs.nixlore.dev>
In-Reply-To: <107294@nixpkgs.nixlore.dev>
References: <107294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107294#issuecomment-749474117
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding of the article, udev rules should match on specific events they care about ("adding the device", in our case), and the linked problem was mostly due to assumptions on a specific set of events. By now matching on `ACTION!="remove"`, we would make it worse, because it'll fire on any other (new) event by default - including `unbind`, when we surely shouldn't start `dlm.service`.

IMHO, matching on the `add` event only seems fine. We start `dlm` when a new device is plugged in (and don't care if it's `dlm` loading firmware, the kernel driver, or if it needs no firmware and emits a `bind` immediately afterwards).

`bind` events shouldn't matter in our case, cause they happen after the `add`, a we don't stop `dlm.service` on unbind/bind either.

The only case I could see how this might be incomplete would be if users manually unbind the device and stop dlm. On a manual `bind` afterwards,  `dlm` won't be started. But that's a very theoretic scenario, and if users manually stop `dlm`, we can expect them to start it as well (or just replug the device, which should fire the `add` event, and get things back to normal).
