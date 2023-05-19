From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdt-language-server crashes on startup
Date: Fri, 19 May 2023 17:41:56 +0000
Message-ID: <232822.c1555020442@nixpkgs.nixlore.dev>
In-Reply-To: <232822@nixpkgs.nixlore.dev>
References: <232822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232822#issuecomment-1555020442
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My config:
```java
if os.getenv("JDTLS") ~= nil then                                                                  
    local jdtls_config = {                                                                         
        cmd = { os.getenv("JDTLS"), '-data' },                                                     
        root_dir = vim.fs.dirname(vim.fs.find({'gradlew', '.git', 'mvnw'}, { upward = true })[1]), 
    }                                                                                              
    require('jdtls').start_or_attach(jdtls_config)                                                 
end                                                                                                
```
Where `JDTLS` is env variable that points to the full path to jdt.

I tried yours btw, not sure what @ does in it, so removed `settings` and `init_options`, and got the same error. 

The project is a maven tomcat web app.
