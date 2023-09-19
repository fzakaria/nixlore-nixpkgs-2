From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3 "Found duplicated packages in closure"
Date: Tue, 19 Sep 2023 04:38:09 +0000
Message-ID: <255810.c1724819948@nixpkgs.nixlore.dev>
In-Reply-To: <255810@nixpkgs.nixlore.dev>
References: <255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255810#issuecomment-1724819948
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found another way to suppress the warnings hence the errors. Apply the following to the packages that throws conflicts in your override:

```
   pyopenssl = super.pyopenssl.overridePythonAttrs(old: {                                                                                                                                                                                 
        catchConflicts = false;                                                                                                                                                                                                              
      });  
```

Obviously this doesn't fix the double packages in the closure problem. Let me see if it works.
