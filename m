From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09: Unexpected change in behaviour of wpa_supplicant
Date: Mon, 02 Nov 2020 12:58:11 +0000
Message-ID: <102457.c720455811@nixpkgs.nixlore.dev>
In-Reply-To: <102457@nixpkgs.nixlore.dev>
References: <102457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102457#issuecomment-720455811
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case, I don't it's a good idea to change /etc manually while using NixOS.

I fully agree but reality sometimes is different from best practices 😉 

> To be fair, it seems (8e3da73) there is already warning that the file is not being used.

The warning is being generated when it is already too late but it surely helps to figure out what is wrong. Perhaps we can extend it a bit to explain what conditions trigger the use of a generated config?


My issue is more with that the behaviour changed unexpectely.
I did not find any reference to the change in the release notes. Should I propose some addendum as a PR to warn other users?


> If you are doing so because of the concern of storing the password/PSKs inside the Nix store, I guess it's a good time to add an option for external storage of passwords.

Not at all as my primary usecase with wifi is a single-user laptop :)
I often find myself in the situation to need ad-hoc changes to the config to get some connectivity. Is there perhaps a feasible way to do that while retaining the generated config? For example like having the generated config dynamically include my other file?
