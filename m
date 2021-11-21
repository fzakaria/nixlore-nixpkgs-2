From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 21 Nov 2021 22:43:01 +0000
Message-ID: <146765.c974911046@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-974911046
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Marco-Sulla I tried upgrading the nix derivation for `frozendict` to the latest commit you released 5 hours ago and there seems to be a lot of tests failing due to pickle errors in our build environment.

> Can you please print `frozendict.__version__`?
```
# If I disable tests
[nix-shell:~/src/nixpkgs]$ python
Python 3.9.6 (default, Oct 31 2021, 15:37:00) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import frozendict
>>> frozendict.__version__
'2.1.0'
```
Build log:
```
@NightmareMoon:~/s/nixpkgs (master) ❯ nix run 'nixpkgs#nix-update' python3Packages.frozendict
[...]
Update 2.0.6 -> 2.1.0 in /Users/tristan/src/nixpkgs/pkgs/development/python-modules/frozendict/default.nix
[...]
The package python3.9-frozendict-2.1.0 will be fetched as follows:
> import /Users/tristan/src/nixpkgs/pkgs/development/interpreters/python/fetchpypi.nix {
>   pname = "frozendict";
>   sha256 = "3f00de72805cf4c9e81b334f3f04809278b967d2fed84552313a0fcce511beb1";
>   version = "2.1.0";
> }
@NightmareMoon:~/s/nixpkgs (master) took 21s ❯ NIX_PATH=nixpkgs=. nix-shell --pure -p python3.pkgs.frozendict
this derivation will be built:
  /nix/store/7anksnsb8jnl4pi4nr5mkh7kr1aqv459-python3.9-frozendict-2.1.0.drv
[...]
Executing pytestCheckPhase                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
============================= test session starts ==============================                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
platform darwin -- Python 3.9.6, pytest-6.2.5, py-1.10.0, pluggy-1.0.0                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
rootdir: /private/tmp/nix-build-python3.9-frozendict-2.1.0.drv-0/frozendict-2.1.0                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
collected 209 items / 4 deselected / 205 selected                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
test/test_frozendict.py ................................................ [ 23%]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
....                                                                     [ 25%]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
test/test_frozendict_c.py ........................FFFFFF........FFF..... [ 47%]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
.......                                                                  [ 51%]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
test/test_frozendict_c_subclass.py .....................FFFFFF.......... [ 69%]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
.............                                                            [ 75%]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
test/test_frozendict_subclass.py ....................................... [ 94%]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
...........                                                              [100%]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
=================================== FAILURES ===================================                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
________________________________ test_pickle[0] ________________________________                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
protocol = 0                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
>   ???                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
<string>:124:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
self = {'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'}                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
proto = 0                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
    def _reduce_ex(self, proto):                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
        assert proto < 2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
        cls = self.__class__                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
        for base in cls.__mro__:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
            if hasattr(base, '__flags__') and not base.__flags__ & _HEAPTYPE:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
                break                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
            new = base.__new__                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
            if isinstance(new, _new_type) and new.__self__ is base:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
                break                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           
        else:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
            base = object # not really reachable                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
        if base is object:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
            state = None                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
        else:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
            if base is cls:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
>               raise TypeError(f"cannot pickle {cls.__name__!r} object")                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
E               TypeError: cannot pickle 'dict' object                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
/nix/store/lrw7ifwnpz7rskfkphq9mj9fwm5i9ldc-python3-3.9.6/lib/python3.9/copyreg.py:70: TypeError                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
________________________________ test_pickle[1] ________________________________                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                                                                                                                                                                                                                                                                                                                                                                                                                                                        
protocol = 1                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
>   ???                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
<string>:124:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
self = {'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'}                                                         
proto = 1                                                                                                                                   

    def _reduce_ex(self, proto):                                                                                                            
        assert proto < 2                                                                                                                    
        cls = self.__class__                                                                                                                
        for base in cls.__mro__:                                                                                                            
            if hasattr(base, '__flags__') and not base.__flags__ & _HEAPTYPE:                                                               
                break                                                                                                                       
            new = base.__new__                                                                                                              
            if isinstance(new, _new_type) and new.__self__ is base:                                                                         
                break                                                                                                                       
        else:                                                                                                                               
            base = object # not really reachable                                                                                            
        if base is object:                                                                                                                  
            state = None                                                                                                                    
        else:                                                                                                                               
            if base is cls:                                                                                                                 
>               raise TypeError(f"cannot pickle {cls.__name__!r} object")                                                                   
E               TypeError: cannot pickle 'dict' object                                                                                      

/nix/store/lrw7ifwnpz7rskfkphq9mj9fwm5i9ldc-python3-3.9.6/lib/python3.9/copyreg.py:70: TypeError                                            
________________________________ test_pickle[2] ________________________________                                                            

fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                    
protocol = 2                                                                                                                                

>   ???                                                                                                                                     
E   _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict                                           

<string>:124: PicklingError                                                                                                                 
________________________________ test_pickle[3] ________________________________                                                            

fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                    
protocol = 3                                                                                                                                

>   ???                                                                                                                                     
E   _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict                                           

<string>:124: PicklingError                                                                                                                 
________________________________ test_pickle[4] ________________________________                                                            

fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                    
protocol = 4                                                                                                                                

>   ???                                                                                                                                     
E   _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict                                           

<string>:124: PicklingError                                                                                                                 
________________________________ test_pickle[5] ________________________________                                                            

fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                    
protocol = 5                                                                                                                                

>   ???                                                                                                                                     
E   _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict                                           

<string>:124: PicklingError                                                                                                                 
__________________________________ test_repr ___________________________________                                                            

fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                    
fd_dict = {'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'}                                                      

>   ???                                                                                                                                     
E   AssertionError                                                                                                                          

<string>:158: AssertionError                                                                                                                
___________________________________ test_str ___________________________________                                                            

fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                    
fd_dict = {'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'}                                                      

>   ???                                                                                                                                     
E   AssertionError                                                                                                                          

<string>:162: AssertionError
_________________________________ test_format __________________________________                                                            

fd = frozendict.frozendict({'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'})                                    
fd_dict = {'Sulla': 'Marco', 'Hicks': 'Bill', frozendict.frozendict({1: 2}): 'frozen'}                                                      

>   ???                                                                                                                                     
E   AssertionError                                                                                                                          

<string>:166: AssertionError                                                                                                                
________________________________ test_pickle[0] ________________________________                                                            

fd = F({'Sulla': 'Marco', 'Hicks': 'Bill', F({1: 2}): 'frozen'}), protocol = 0                                                              

>   ???                                                                                                                                     

<string>:124:                                                                                                                               
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _                                                             

self = {'Sulla': 'Marco', 'Hicks': 'Bill', F({1: 2}): 'frozen'}, proto = 0                                                                  

    def _reduce_ex(self, proto):                                                                                                            
        assert proto < 2                                                                                                                    
        cls = self.__class__                                                                                                                
        for base in cls.__mro__:                                                                                                            
            if hasattr(base, '__flags__') and not base.__flags__ & _HEAPTYPE:                                                               
                break                                                                                                                       
            new = base.__new__                                                                                                              
            if isinstance(new, _new_type) and new.__self__ is base:                                                                         
                break                                                                                                                       
        else:                                                                                                                               
            base = object # not really reachable                                                                                            
        if base is object:                                                                                                                  
            state = None                                                                                                                    
        else:                                                                                                                               
            if base is cls:                                                                                                                 
>               raise TypeError(f"cannot pickle {cls.__name__!r} object")                                                                   
E               TypeError: cannot pickle 'dict' object                                                                                      

/nix/store/lrw7ifwnpz7rskfkphq9mj9fwm5i9ldc-python3-3.9.6/lib/python3.9/copyreg.py:70: TypeError                                            
________________________________ test_pickle[1] ________________________________                                                            

fd = F({'Sulla': 'Marco', 'Hicks': 'Bill', F({1: 2}): 'frozen'}), protocol = 1                                                              

>   ???                                                                                                                                     

<string>:124:                                                                                                                               
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _                                                             

self = {'Sulla': 'Marco', 'Hicks': 'Bill', F({1: 2}): 'frozen'}, proto = 1                                                                  

    def _reduce_ex(self, proto):                                                                                                            
        assert proto < 2                                                                                                                    
        cls = self.__class__                                                                                                                
        for base in cls.__mro__:                                                                                                            
            if hasattr(base, '__flags__') and not base.__flags__ & _HEAPTYPE:                                                               
                break                                                                                                                       
            new = base.__new__                                                                                                              
            if isinstance(new, _new_type) and new.__self__ is base:                                                                         
                break                                                                                                                       
        else:                                                                                                                               
            base = object # not really reachable                                                                                            
        if base is object:                                                                                                                  
            state = None                                                                                                                    
        else:                                                                                                                               
            if base is cls:                                                                                                                 
>               raise TypeError(f"cannot pickle {cls.__name__!r} object")                                                                   
E               TypeError: cannot pickle 'dict' object                                                                                      

/nix/store/lrw7ifwnpz7rskfkphq9mj9fwm5i9ldc-python3-3.9.6/lib/python3.9/copyreg.py:70: TypeError                                            
________________________________ test_pickle[2] ________________________________                                                            

fd = F({'Sulla': 'Marco', 'Hicks': 'Bill', F({1: 2}): 'frozen'}), protocol = 2                                                              

>   ???                                                                                                                                     
E   _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict                                           

<string>:124: PicklingError                                                                                                                 
________________________________ test_pickle[3] ________________________________                                                            

fd = F({'Sulla': 'Marco', 'Hicks': 'Bill', F({1: 2}): 'frozen'}), protocol = 3                                                              

>   ???                                                                                                                                     
E   _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict                                           

<string>:124: PicklingError                                                                                                                 
________________________________ test_pickle[4] ________________________________                                                            

fd = F({'Sulla': 'Marco', 'Hicks': 'Bill', F({1: 2}): 'frozen'}), protocol = 4                                                              

>   ???                                                                                                                                     
E   _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict                                           

<string>:124: PicklingError                                                                                                                 
________________________________ test_pickle[5] ________________________________                                                            

fd = F({'Sulla': 'Marco', 'Hicks': 'Bill', F({1: 2}): 'frozen'}), protocol = 5                                                              

>   ???                                                                                                                                     
E   _pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict                                           

<string>:124: PicklingError                                                                                                                 
=========================== short test summary info ============================                                                            
FAILED test/test_frozendict_c.py::test_pickle[0] - TypeError: cannot pickle '...                                                            
FAILED test/test_frozendict_c.py::test_pickle[1] - TypeError: cannot pickle '...                                                            
FAILED test/test_frozendict_c.py::test_pickle[2] - _pickle.PicklingError: Can...                                                            
FAILED test/test_frozendict_c.py::test_pickle[3] - _pickle.PicklingError: Can...                                                            
FAILED test/test_frozendict_c.py::test_pickle[4] - _pickle.PicklingError: Can...                                                            
FAILED test/test_frozendict_c.py::test_pickle[5] - _pickle.PicklingError: Can...                                                            
FAILED test/test_frozendict_c.py::test_repr - AssertionError                                                                                
FAILED test/test_frozendict_c.py::test_str - AssertionError                                                                                 
FAILED test/test_frozendict_c.py::test_format - AssertionError                                                                              
FAILED test/test_frozendict_c_subclass.py::test_pickle[0] - TypeError: cannot...                                                            
FAILED test/test_frozendict_c_subclass.py::test_pickle[1] - TypeError: cannot...                                                            
FAILED test/test_frozendict_c_subclass.py::test_pickle[2] - _pickle.PicklingE...                                                            
FAILED test/test_frozendict_c_subclass.py::test_pickle[3] - _pickle.PicklingE...                                                            
FAILED test/test_frozendict_c_subclass.py::test_pickle[4] - _pickle.PicklingE...                                                            
FAILED test/test_frozendict_c_subclass.py::test_pickle[5] - _pickle.PicklingE...                                                            
================= 15 failed, 190 passed, 4 deselected in 0.38s =================                                                            
error: builder for '/nix/store/7anksnsb8jnl4pi4nr5mkh7kr1aqv459-python3.9-frozendict-2.1.0.drv' failed with exit code 1;                    
       last 10 log lines:                                                                                                                   
       > FAILED test/test_frozendict_c.py::test_repr - AssertionError                                                                       
       > FAILED test/test_frozendict_c.py::test_str - AssertionError                                                                        
       > FAILED test/test_frozendict_c.py::test_format - AssertionError                                                                     
       > FAILED test/test_frozendict_c_subclass.py::test_pickle[0] - TypeError: cannot...                                                   
       > FAILED test/test_frozendict_c_subclass.py::test_pickle[1] - TypeError: cannot...                                                   
       > FAILED test/test_frozendict_c_subclass.py::test_pickle[2] - _pickle.PicklingE...                                                   
       > FAILED test/test_frozendict_c_subclass.py::test_pickle[3] - _pickle.PicklingE...                                                   
       > FAILED test/test_frozendict_c_subclass.py::test_pickle[4] - _pickle.PicklingE...                                                   
       > FAILED test/test_frozendict_c_subclass.py::test_pickle[5] - _pickle.PicklingE...                                                   
       > ================= 15 failed, 190 passed, 4 deselected in 0.38s =================                                                   
       For full logs, run 'nix log /nix/store/7anksnsb8jnl4pi4nr5mkh7kr1aqv459-python3.9-frozendict-2.1.0.drv'.
```
