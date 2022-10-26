From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto hashedPasswordFile
Date: Wed, 26 Oct 2022 10:42:00 +0000
Message-ID: <197758.c1291838688@nixpkgs.nixlore.dev>
In-Reply-To: <197758@nixpkgs.nixlore.dev>
References: <197758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197758#issuecomment-1291838688
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're right, that file contains an extraneous prefix. unfortunately mosquitto doesn't use a standard password format for either of it's supported hash types, so we can't used `mkpasswd` to generate the files (the standard sha512 format it can't read, and its sha512-pbkdf2 format collides with what crypt uses for scrypt! :unamused:)

unfortunately the only solution for this we can think of is to amend the option with instructions to remove the user name from the generated password file. :slightly_frowning_face: 

> Also a possibility for just one passwordfile would be nice because thats the way mosquitto wants it and the files are combined by a script anyway.

that would be possible, but it's not really what the module wants to do. the password file specifies which user names are allowable, the ACLs then use those—specifying a fully-formed password file would allow (and require) user names to be configured twice, which is a good way to introduce inconsistencies into the config.
