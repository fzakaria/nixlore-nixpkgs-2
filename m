From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium: 4.12.0 -> 4.14.0
Date: Tue, 03 Oct 2023 23:54:46 +0000
Message-ID: <257728.c1745904267@nixpkgs.nixlore.dev>
In-Reply-To: <257728@nixpkgs.nixlore.dev>
References: <257728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257728#issuecomment-1745904267
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this is on x86_64-linux. These same commands work with selenium 4.8.
```
with import ~/nixpkgs {};

mkShell {
  name = "python-devel";
  venvDir = "venv";

  nativeBuildInputs = [ chromedriver ];
 
  buildInputs = with python3Packages; [ selenium ];
}
```
```bash
$ nix-shell
$ python
>>> from selenium import webdriver
>>> browser = webdriver.Chrome()                                                                                                                                                                                                                                                                                      
Traceback (most recent call last):                                                                                                                                                                                                                                                                                        
  File "<stdin>", line 1, in <module>                                                                                                                                                                                                                                                                                         
  File "/nix/store/vz7incjb6l9234l2mr7ajbhysw1mvjdg-python3.10-selenium-4.13.0/lib/python3.10/site-packages/selenium/webdriver/chrome/webdriver.py", line 45, in __init__                                                                                                                                                     
    super().__init__(                                                                                                                                                                                                                                                                                                         
  File "/nix/store/vz7incjb6l9234l2mr7ajbhysw1mvjdg-python3.10-selenium-4.13.0/lib/python3.10/site-packages/selenium/webdriver/chromium/webdriver.py", line 56, in __init__                                                                                                                                                   
    super().__init__(                                                                                                                                                                                                                                                                                                         
  File "/nix/store/vz7incjb6l9234l2mr7ajbhysw1mvjdg-python3.10-selenium-4.13.0/lib/python3.10/site-packages/selenium/webdriver/remote/webdriver.py", line 205, in __init__                                                                                                                                                    
    self.start_session(capabilities)                                                                                                                                                                                                                                                                                          
  File "/nix/store/vz7incjb6l9234l2mr7ajbhysw1mvjdg-python3.10-selenium-4.13.0/lib/python3.10/site-packages/selenium/webdriver/remote/webdriver.py", line 289, in start_session                                                                                                                                               
    response = self.execute(Command.NEW_SESSION, caps)["value"]                                                                                                                                                                                                                                                               
  File "/nix/store/vz7incjb6l9234l2mr7ajbhysw1mvjdg-python3.10-selenium-4.13.0/lib/python3.10/site-packages/selenium/webdriver/remote/webdriver.py", line 344, in execute                                                                                                                                                     
    self.error_handler.check_response(response)                                                                                                                                                                                                                                                                               
  File "/nix/store/vz7incjb6l9234l2mr7ajbhysw1mvjdg-python3.10-selenium-4.13.0/lib/python3.10/site-packages/selenium/webdriver/remote/errorhandler.py", line 229, in check_response                                                                                                                                           
    raise exception_class(message, screen, stacktrace)                                                                                                                                                                                                                                                                        
selenium.common.exceptions.SessionNotCreatedException: Message: session not created: Chrome failed to start: exited normally.                                                                                                                                                                                                 
  (session not created: DevToolsActivePort file doesn't exist)                                                                                                                                                                                                                                                                
  (The process started from chrome location /home/sdh/.cache/selenium/chrome/linux64/117.0.5938.92/chrome is no longer running, so ChromeDriver is assuming that Chrome has crashed.)
Stacktrace:                                                                                                                                                                                                                                                                                                                   
#0 0x55af144ce6b3 <unknown>                                                    
#1 0x55af141a41e7 <unknown>                                                    
#2 0x55af141d7526 <unknown>                                                    
#3 0x55af141d369c <unknown>                                                    
#4 0x55af1421623a <unknown>                                                    
#5 0x55af1420ce93 <unknown>                                                    
#6 0x55af141df934 <unknown>                                                    
#7 0x55af141e071e <unknown>                                                    
#8 0x55af14493cb8 <unknown>                                                    
#9 0x55af14497bf0 <unknown>                                                    
#10 0x55af144a219c <unknown>                                                   
#11 0x55af14498808 <unknown>                                                   
#12 0x55af1446527f <unknown>                                                   
#13 0x55af144bce88 <unknown>                                                   
#14 0x55af144bd059 <unknown>                                                   
#15 0x55af144cd843 <unknown>                                                   
#16 0x7fcd1beecdd4 start_thread 
```
