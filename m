From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Sun, 08 May 2022 08:21:58 +0000
Message-ID: <155121.c1120373362@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1120373362
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I would use `knownVulnerabilities` to mark all EOL versions as insecure.
> > 
> > 
> > Nice! I will try to use #172009 as umbrella PR to all this Mongo issues.
> 
> Good idea. Looking at that PR I would probably not set the default to 5.0.x as this is licensed with the SSPL. I think the last versions licensed with the prior open source compliant AGPL are 4.0.3 and 4.1.4. see https://en.wikipedia.org/wiki/MongoDB#Licensing

I am checking it, but I think only 3.x was fully free, if I am checking right files:

- https://github.com/mongodb/mongo/blob/v4.0/LICENSE-Community.txt
- https://github.com/mongodb/mongo/blob/v4.2/LICENSE-Community.txt
- https://github.com/mongodb/mongo/blob/v4.4/LICENSE-Community.txt
- https://github.com/mongodb/mongo/blob/v5.0/LICENSE-Community.txt

And from https://www.mongodb.com/community/licensing:

_Free Software Foundation's [GNU AGPL v3.0](http://www.gnu.org/licenses/agpl-3.0.html) (for all versions released prior to October 16, 2018)._


Based in Mongo's lifecycle, I think only for a brief period of time, v4.0 did not use SSPL:

https://www.mongodb.com/support-policy/lifecycles

See https://github.com/mongodb/mongo/blob/r4.0.1/LICENSE-Community.txt and after 4.0.3, all versions is using SSPL https://github.com/mongodb/mongo/blob/r4.0.4/LICENSE-Community.txt 

If I am not wrong, I think 4.1 was a Rapid Release (https://www.mongodb.com/docs/manual/reference/versioning/#rapid-releases). 

So to keep a free version, a downgrade to v4.0 will be needed, from 4.0.27 to 4.0.3.

As much as it would be nice to have Mongo in Hydra cache, I don't think the downgrade is worth it.
