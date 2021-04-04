From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache HTTPD module - structrured configuration
Date: Sun, 04 Apr 2021 13:14:05 +0000
Message-ID: <118437.c813031024@nixpkgs.nixlore.dev>
In-Reply-To: <118437@nixpkgs.nixlore.dev>
References: <118437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118437#issuecomment-813031024
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created this PR because I'm experimenting with my own distro based on NixOS (don't worry it's not a competitor to NixOS as its aimed at containers and aims to ditch systemd), and I wanted to try to create a structural module for apache.

I personally really dislike writing other languages inline in Nix, because you don't get any benefit and you loose syntax highlighting, the only other two options are structured configs like what I have implemented or including an additional file which then requires substitution and is generally a PITA. 

The downside to this approach is of course that one has to actually learn to write the config in this format, but there is also the option to just use strings as the top-level list will happily accept strings and add them verbatim into the result. 

The top-level type is a list due the alphabetic sorting of attribute sets. The idea is that directives, of which you don't care about the order, you can just stuff into one attrset and if you need `LoadModule` directives at the top, just create another attrset and add them at top of the list since lists don't sort. Also merging attrsets would be impossible while keeping ordering sane, therefore this list approach also allows for "free" `extraConfig`-like behaviour, it all just gets concatenated.

I haven't used the existing module, but I've used some other modules which used the same `extraConfig` based approach. I know I didn't like it. I much prefer the generator based approach like the HashiCorp Nomad module. I have used Apache on other distros and it was an immense pain due to the "batteries included" nature, that's why I'd like for this module to have the ability to disable everything except for the generator. Writing a whole apache config by hand in strings is unimaginable while with this structured approach you can keep your sanity.

While I agree that apache is older and less used nowadays than Nginx, I personally still use apache just because I decided why not, and supporting it still seems like a good idea, since It's not completely obsolete yet. Oh and I picked apache for this rework just because that was what I needed at the time, I'm planning to do Nginx next, I don't see why a similar parser couldn't generate an Nginx config file too.

And the seasoned apache sysadmin can use strings in the list if they so please. Actually now that I think about it, it's possible that even the existing module would work with this since it would just dump strings into the list, in other words this new module is backwards compatible by accident :laughing: .

And I don't think that was a brain dump, this is a huge change and needs lots of discussion, I was at first considering opening an RFC but @ethancedwards8 talked me out of it.
