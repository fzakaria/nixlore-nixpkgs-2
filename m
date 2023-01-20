From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sage does not build anymore
Date: Fri, 20 Jan 2023 02:00:10 +0000
Message-ID: <211696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211696
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sage does not build anymore since  a few days (2023-01-14), while it was building fine before. Hydra job: https://hydra.nixos.org/build/205907241

Seems to be because of some failing tests, notably caused by deprecated stuff:
```
matplotlib._api.deprecation.MatplotlibDeprecationWarning: Passing the angle parameter of __init__() positionally is deprecated since Matplotlib 3.6; the parameter will become keyword-only two minor releases later.
    Graphics object consisting of 1 graphics primitive
```
or
```
    DeprecationWarning: on_submit is deprecated. Instead, set the .continuous_update attribute to False and observe the value changing with: mywidget.observe(callback, 'value').
    Manual interactive function <function riemann_sum at 0x7fff87cf67a0> with 9 widgets
      title: HTMLText(value='<h2>Riemann integral with random sampling</h2>')
      f: EvalText(value='x^2+1', description='$f(x)=$', layout=Layout(max_width='41em'))
      n: IntSlider(value=5, description='# divisions', max=30, min=1)
      hr1: HTMLText(value='<hr>')
      interval_input: ToggleButtons(description='Integration interval', options=('from slider', 'from keyboard'), value='from slider')
      interval_s: IntRangeSlider(value=(0, 2), description='slider: ', max=10, min=-5)
      interval_g: Grid(value=[[0, 2]], children=(Label(value='keyboard: '), VBox(children=(EvalText(value='0', layout=Layout(max_width='5em')),)), VBox(children=(EvalText(value='2', layout=Layout(max_width='5em')),))))
      hr2: HTMLText(value='<hr>')
      list_table: Checkbox(value=False, description='List table')
```
I also saw one
```
    sage.repl.rich_output.display_manager.RichReprWarning: Exception in _rich_repr_ while displaying object: ufunc 'isfinite' not supported for the input types, and the inputs could not be safely coerced to any supported types according to the casting rule ''safe''
    Graphics object consisting of 2 graphics primitives
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install sage or sageWithDoc

### Notify maintainers
@timokau
@omasanori
@7c6f434c
@collares

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211696
