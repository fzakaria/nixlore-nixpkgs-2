From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Wed, 04 Jan 2023 10:49:39 +0000
Message-ID: <208766.c1370768488@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1370768488
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know perl also, but shouldn't it be like this:

```
    } else {
        $u->{uid} = allocUid($name, $u->{isSystemUser}) if !defined $u->{uid};

        if (defined $u->{hashedPassword}) {
            # a set hashedPassword doesn't need any change and superseeds the rest
        } elsif (defined $u->{initialPassword}) {
            $u->{hashedPassword} = hashPassword($u->{initialPassword});
        } elsif (defined $u->{initialHashedPassword}) {
            $u->{hashedPassword} = $u->{initialHashedPassword};
        }
    }
```
